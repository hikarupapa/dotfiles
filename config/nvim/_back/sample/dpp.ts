import {
    BaseConfig,
    ContextBuilder,
    Dpp,
    Plugin,
} from "jsr:@shougo/dpp-vim@~3.1.0/types";
// import { Denops, fn } from "jsr:@shougo/dpp-vim@~3.1.0/types";

// type Toml = {
//     hooks_file?: string;
//     ftplugins?: Record<string, string>;
//     plugins?: Plugin[];
// };
import type {
  Ext as TomlExt,
  Params as TomlParams,
} from "jsr:@shougo/dpp-ext-toml@~1.3.0";

// type LazyMakeStateResult = {
//     plugins: Plugin[];
//     stateLines: string[];
// };
import type {
  Ext as LazyExt,
  LazyMakeStateResult,
  Params as LazyParams,
} from "jsr:@shougo/dpp-ext-lazy@~1.5.0";

export class Config extends BaseConfig {
    override async config(args: {
        denops: Denops;
        contextBuilder: ContextBuilder;
        basePath: string;
        dpp: Dpp;
    }): Promise<{
        plugins: Plugin[];
        stateLines: string[];
    }> {
        args.contextBuilder.setGlobal({
            protocols: ["git"],
        });

        const [context, options] = await args.contextBuilder.get(args.denops);
        const dotfilesDir = "C:/Users/dgs00208/AppData/Local/nvim";

        // use toml
        const tomls: Toml[] = [];
        const toml = (await args.dpp.extAction(
            args.denops,
            context,
            options,
            "toml",
            "load",
            {
                path: await fn.expand(args.denops, dotfilesDir + "/dein.toml"),
                //path: `${dotfilesDir}/dein.toml`,
                options: {
                    lazy: false,
                },
            }
        )) as Toml | undefined;
        if (toml) {
            tomls.push(toml);
        }

        const lazyToml = (await args.dpp.extAction(
            args.denops,
            context,
            options,
            "toml",
            "load",
            {
                path: await fn.expand(
                    args.denops,
                    dotfilesDir + "/dein_lazy.toml"
                ),
                //path: `${dotfilesDir}/dein_lazy.toml`,
                options: {
                    lazy: true,
                },
            }
        )) as Toml | undefined;
        if (lazyToml) {
            tomls.push(lazyToml);
        }

        const recordPlugins: Record<string, Plugin> = {};
        const ftplugins: Record<string, string> = {};
        const hooksFiles: string[] = [];

        tomls.forEach((toml) => {
            for (const plugin of toml.plugins) {
                recordPlugins[plugin.name] = plugin;
            }

            if (toml.ftplugins) {
				margeFtplugins(ftplugins, toml.ftplugins); // my add
                /*for (const filetype of Object.keys(toml.ftplugins)) {
                    if (ftplugins[filetype]) {
                        ftplugins[filetype] += `\n${toml.ftplugins[filetype]}`;
                    } else {
                        ftplugins[filetype] = toml.ftplugins[filetype];
                    }
                }*/
            }
			
			if (toml.multiple_hooks) {
				multipleHooks = multipleHooks.concat(toml.multiple_hooks);
			}

            if (toml.hooks_file) {
                hooksFiles.push(toml.hooks_file);
            }
        });

        /*// use local
        const localPlugins = (await args.dpp.extAction(
            args.denops,
            context,
            options,
            "local",
            "local",
            {
                directory: "~/work",
                options: {
                    frozen: true,
                    merged: false,
                },
            }
        )) as Plugin[] | undefined;

        if (localPlugins) {
            // Merge localPlugins
            for (const plugin of localPlugins) {
                if (plugin.name in recordPlugins) {
                    recordPlugins[plugin.name] = Object.assign(
                        recordPlugins[plugin.name],
                        plugin
                    );
                } else {
                    recordPlugins[plugin.name] = plugin;
                }
            }
        }*/

        // use lazy
        const lazyResult = (await args.dpp.extAction(
            args.denops,
            context,
            options,
            "lazy",
            "makeState",
            {
                plugins: Object.values(recordPlugins),
            }
        )) as LazyMakeStateResult | undefined;

        //console.log(lazyResult);

        return {
            ftplugins,
            hooksFiles,
			multipleHooks,
            plugins: lazyResult?.plugins ?? [],
            stateLines: lazyResult?.stateLines ?? [],
        };
    }
}