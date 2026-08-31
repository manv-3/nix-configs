   { config, pkgs, ... }:                                                                                                                                                                           
                                                                                                                                                                                                     
    let                                                                                                                                                                                              
      alg-rgb = config.boot.kernelPackages.callPackage ({ stdenv, lib, fetchFromGitHub, kernel }:                                                                                                    
        stdenv.mkDerivation rec {                                                                                                                                                                    
          pname = "alg-rgb";                                                                                                                                                                         
          version = "0.1.1";                                                                                                                                                                         
                                                                                                                                                                                                     
          src = fetchFromGitHub {                                                                                                                                                                    
            owner = "24kaushik";                                                                                                                                                                     
            repo = "alg-cli";                                                                                                                                                                        
            rev = "038d6289dd38f92d9c321d87ee6203fc63767143";                                                                                                                                        
            sha256 = "0nn56d68ljd3l9px72mncs076jng18j0pvqls47m0191jc4v54ch";                                                                                                                         
          };                                                                                                                                                                                         
                                                                                                                                                                                                     
          nativeBuildInputs = kernel.moduleBuildDependencies;                                                                                                                                        
                                                                                                                                                                                                     
          buildPhase = ''                                                                                                                                                                            
            runHook preBuild                                                                                                                                                                         
            make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/kernel modules                                                                                                  
            $CC -O2 -Wall -Iinclude cli/alg-rgb.c -o cli/alg-rgb                                                                                                                                     
            runHook postBuild                                                                                                                                                                        
          '';                                                                                                                                                                                        
                                                                                                                                                                                                     
          installPhase = ''                                                                                                                                                                          
            runHook preInstall                                                                                                                                                                       
            install -D -m 644 kernel/alg_rgb.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86/alg_rgb.ko                                                                      
            install -D -m 755 cli/alg-rgb $out/bin/alg-rgb                                                                                                                                           
            install -D -m 644 udev/99-alg-rgb.rules $out/lib/udev/rules.d/99-alg-rgb.rules
            runHook postInstall
          '';
  
          meta = with lib; {
            description = "Native Linux RGB keyboard control for Acer ALG laptops";
            homepage = "https://github.com/24kaushik/alg-cli";
            license = licenses.gpl2Only;
            platforms = platforms.linux;
          };
        }
      ) {};
    in
    {
      boot.extraModulePackages = [ alg-rgb ];
      boot.kernelModules = [ "alg_rgb" ];
  
      environment.systemPackages = [ alg-rgb ];
      services.udev.packages = [ alg-rgb ];
  
      users.groups.alg-rgb = {};
      users.users.ms.extraGroups = [ "alg-rgb" ];
    }
