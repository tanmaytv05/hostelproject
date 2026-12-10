import React, { useState, useEffect } from 'react';
import axios from 'axios';
import { NavLink, useNavigate } from 'react-router-dom';
import { 
  HiHome, HiUserGroup, HiOfficeBuilding, HiExclamation, 
  HiCurrencyRupee, HiLogout, HiClipboardList, 
  HiOutlineSpeakerphone, HiOutlineCube, HiOutlineCalendar, HiOutlineUserGroup,
  HiShieldCheck, HiChatAlt2, HiLightningBolt, HiQrcode, HiBell, HiCheckCircle
} from 'react-icons/hi';


const Sidebar = ({ isOpen = true, onClose }) => {
  const navigate = useNavigate();
  const user = JSON.parse(localStorage.getItem('user'));
  const [unreadCount, setUnreadCount] = useState(0);

  useEffect(() => {
    const fetchUnread = async () => {
      try {
        const token = localStorage.getItem('token');
        if (!token) return;
        const res = await axios.get('/api/messages/unread-count', { headers: { Authorization: `Bearer ${token}` } });
        setUnreadCount(res.data.count);
      } catch (err) {}
    };
    fetchUnread();
    const interval = setInterval(fetchUnread, 30000);
    return () => clearInterval(interval);
  }, []);

  const handleLogout = () => {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
    navigate('/login');
  };

  const navItems = [
    { name: 'Dashboard', path: '/', icon: <HiHome />, roles: ['admin', 'warden', 'student', 'security'] },
    { name: 'Dashboard', path: '/parent/dashboard', icon: <HiHome />, roles: ['parent'] },

    { name: 'My Profile', path: '/profile', icon: <HiUserGroup />, roles: ['student'] },
    { name: 'Work Profile', path: '/staff-profile', icon: <HiUserGroup />, roles: ['admin', 'warden', 'security'] },
    { name: 'Hostel Network', path: '/network', icon: <HiOutlineUserGroup />, roles: ['student', 'warden'] },
    { name: 'Gate Pass', path: '/security-scan', icon: <HiLightningBolt />, roles: ['security'] },
    { name: 'Notices', path: '/notices', icon: <HiOutlineSpeakerphone />, roles: ['admin', 'warden', 'student'] },
    { name: 'Mess Menu', path: '/mess-menu', icon: <HiOutlineCalendar />, roles: ['admin', 'warden', 'student'] },
    { name: 'Inventory', path: '/inventory', icon: <HiOutlineCube />, roles: ['admin', 'warden'] },
    { name: 'Community', path: '/staff', icon: <HiOutlineUserGroup />, roles: ['admin'] },
    { name: 'Students', path: '/students', icon: <HiUserGroup />, roles: ['admin', 'warden'] },
    { name: 'Attendance', path: '/attendance', icon: <HiClipboardList />, roles: ['admin', 'warden'] },
    { name: 'Rooms', path: '/rooms', icon: <HiOfficeBuilding />, roles: ['admin', 'warden'] },
    { name: 'Complaints', path: '/complaints', icon: <HiExclamation />, roles: ['admin', 'student', 'warden'] },
    { name: 'Fees', path: '/fees', icon: <HiCurrencyRupee />, roles: ['admin', 'student', 'warden'] },
    { name: 'Leave', path: '/leaves', icon: <HiClipboardList />, roles: ['admin', 'student', 'warden'] },

    { name: 'Duty Roster', path: '/security', icon: <HiShieldCheck />, roles: ['security'] },

    { name: 'Messages', path: '/admin-messages', icon: <HiChatAlt2 />, roles: ['admin', 'warden', 'student'] },

    // QR Attendance
    { name: 'QR Attendance', path: '/qr-attendance', icon: <HiQrcode />, roles: ['admin', 'warden'] },
    { name: 'Scan QR', path: '/qr-scan', icon: <HiQrcode />, roles: ['student'] },

    // Parent Portal (parent role)
    { name: 'Attendance', path: '/parent/attendance', icon: <HiCheckCircle />, roles: ['parent'] },
    { name: 'Fees', path: '/parent/fees', icon: <HiCurrencyRupee />, roles: ['parent'] },
    { name: 'Leaves', path: '/parent/leaves', icon: <HiClipboardList />, roles: ['parent'] },
    { name: 'Complaints', path: '/parent/complaints', icon: <HiExclamation />, roles: ['parent'] },
    { name: 'Notifications', path: '/parent/notifications', icon: <HiBell />, roles: ['parent'] },

    // Admin: Manage Parents
    { name: 'Parents', path: '/manage-parents', icon: <HiUserGroup />, roles: ['admin', 'warden'] },
  ];


  return (
    <aside
      className={`
        fixed lg:static top-16 bottom-0 left-0 z-30 h-full
        bg-white border-r border-slate-200/90 flex flex-col shadow-sm
        transition-all duration-200 ease-in-out overflow-hidden shrink-0
        ${isOpen ? 'w-64 p-5 translate-x-0' : 'w-0 p-0 border-r-0 -translate-x-full lg:translate-x-0'}
      `}
    >
      <nav className="flex-1 space-y-1 overflow-y-auto overscroll-contain pr-1">
        {navItems.filter(item => item.roles.includes(user.role)).map((item) => (
          <NavLink
            key={item.name}
            to={item.path}
            className={({ isActive }) => `
              flex items-center gap-3 px-3.5 py-2.5 rounded-xl transition-all duration-150
              ${isActive
                ? 'bg-indigo-50 text-indigo-700 font-semibold border border-indigo-100 shadow-sm'
                : 'text-slate-600 hover:bg-slate-100/80 hover:text-slate-900'}
            `}
            onClick={() => {
              if (item.name === 'Messages') {
                setUnreadCount(0);
              }
              if (window.innerWidth < 1024 && onClose) {
                onClose();
              }
            }}
          >
            <span className="text-lg">{item.icon}</span>
            <span className="text-sm flex-1">{item.name}</span>
            {item.name === 'Messages' && unreadCount > 0 && (
              <span className="bg-rose-500 text-white text-[10px] font-bold px-2 py-0.5 rounded-full">
                {unreadCount}
              </span>
            )}
          </NavLink>
        ))}
      </nav>

      <div className="mt-auto pt-5 border-t border-slate-200/80">
        <div className="flex items-center gap-3 mb-4 px-2 py-2 rounded-xl bg-slate-50 border border-slate-200/60">
          <div className="w-8 h-8 rounded-full bg-indigo-100 flex items-center justify-center text-indigo-700 font-bold text-xs">
            {user.name.charAt(0)}
          </div>
          <div className="flex-1 min-w-0">
            <p className="text-sm font-semibold text-slate-900 truncate">{user.name}</p>
            <p className="text-[10px] text-slate-500 uppercase tracking-wider font-semibold">{user.role}</p>
          </div>
        </div>
        <button 
          onClick={handleLogout}
          className="w-full flex items-center gap-3 px-3.5 py-2.5 text-rose-600 hover:bg-rose-50 rounded-xl transition-all font-medium text-sm"
        >
          <HiLogout className="text-lg" />
          <span>Logout</span>
        </button>
      </div>
    </aside>
  );
};

export default Sidebar;
