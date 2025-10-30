import os
import random
import string
import getpass
import platform
import pwd

def get_current_user_info():
    """获取当前用户信息"""
    try:
        # 获取用户名
        username = getpass.getuser()
        
        # 获取用户主目录
        user_home = os.path.expanduser("~")
        
        # 获取系统信息
        system_info = platform.uname()
        
        # 获取用户ID和组ID
        uid = os.getuid()
        gid = os.getgid()
        
        # 获取用户详细信息
        user_info = pwd.getpwuid(uid)
        full_name = user_info.pw_gecos
        user_shell = user_info.pw_shell
        user_dir = user_info.pw_dir
        
        return {
            'username': username,
            'home_directory': user_home,
            'system': system_info.system,
            'node_name': system_info.node,
            'release': system_info.release,
            'version': system_info.version,
            'machine': system_info.machine,
            'processor': system_info.processor,
            'uid': uid,
            'gid': gid,
            'full_name': full_name,
            'shell': user_shell,
            'user_directory': user_dir
        }
    except Exception as e:
        print(f"Error getting user info: {e}")
        return None

def generate_random_filename(extension=".ps1"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}{extension}"

def create_powershell_script(user_info):
    """创建PowerShell脚本内容"""
    ps_script = f"""# PowerShell Script Generated with Current User Information

# Current User Information
Write-Host "Current User Information" -ForegroundColor Green
Write-Host "=========================" -ForegroundColor Green

# Username
Write-Host "Username: {user_info['username']}"

# Full Name (if available)
Write-Host "Full Name: {user_info['full_name']}"

# Home Directory
Write-Host "Home Directory: {user_info['user_directory']}"

# System Information
Write-Host "System: {user_info['system']}"
Write-Host "Node Name: {user_info['node_name']}"
Write-Host "Release: {user_info['release']}"
Write-Host "Version: {user_info['version']}"
Write-Host "Machine: {user_info['machine']}"
Write-Host "Processor: {user_info['processor']}"

# UID and GID (Note: These are Unix/Linux specific, not typically used in PowerShell on Windows)
Write-Host "User ID: {user_info['uid']}"
Write-Host "Group ID: {user_info['gid']}"

# Shell (Note: This is Unix/Linux specific)
Write-Host "Default Shell: {user_info['shell']}"

Write-Host ""
Write-Host "End of User Information" -ForegroundColor Green
"""
    return ps_script

def main():
    # 获取当前用户信息
    user_info = get_current_user_info()
    
    if user_info is None:
        print("Failed to get user information")
        return
    
    # 生成随机文件名
    filename = generate_random_filename(".ps1")
    
    # 创建PowerShell脚本内容
    ps_script = create_powershell_script(user_info)
    
    # 保存到文件
    with open(filename, 'w') as f:
        f.write(ps_script)
    
    print(f"PowerShell script saved to: {filename}")
    print(f"File contains current user information for user: {user_info['username']}")

if __name__ == "__main__":
    main()