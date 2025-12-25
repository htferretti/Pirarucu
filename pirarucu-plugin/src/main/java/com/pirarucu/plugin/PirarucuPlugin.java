package com.pirarucu.plugin;

import org.bukkit.Bukkit;
import org.bukkit.ChatColor;
import org.bukkit.command.Command;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.Player;
import org.bukkit.plugin.java.JavaPlugin;
import org.jetbrains.annotations.NotNull;

public class PirarucuPlugin extends JavaPlugin {

    @Override
    public void onEnable() {
        // Salva a configuração padrão se não existir
        saveDefaultConfig();
        
        // Log de inicialização
        getLogger().info("Plugin Pirarucu foi habilitado com sucesso!");
        getLogger().info("Versão: " + getDescription().getVersion());
        getLogger().info("Autor: " + getDescription().getAuthors());
    }

    @Override
    public void onDisable() {
        // Log de desligamento
        getLogger().info("Plugin Pirarucu foi desabilitado!");
    }

    @Override
    public boolean onCommand(@NotNull CommandSender sender, @NotNull Command command, @NotNull String label, @NotNull String[] args) {
        if (command.getName().equalsIgnoreCase("pirarucu")) {
            if (sender instanceof Player) {
                Player player = (Player) sender;
                player.sendMessage(ChatColor.GREEN + "Bem-vindo ao servidor Pirarucu!");
                player.sendMessage(ChatColor.AQUA + "Plugin versão: " + getDescription().getVersion());
            } else {
                sender.sendMessage("Este comando só pode ser executado por jogadores!");
            }
            return true;
        }
        return false;
    }
}
