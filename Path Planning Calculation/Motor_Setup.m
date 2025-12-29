
motor.lib_name = 'dxl_x64_c';

% Load Libraries
if ~libisloaded(motor.lib_name)
    [motor.notfound, motor.warnings] = loadlibrary(motor.lib_name, 'dynamixel_sdk.h', 'addheader', 'port_handler.h', 'addheader', 'packet_handler.h', 'addheader', 'group_sync_write.h', 'addheader', 'group_bulk_read.h');
end

% Control table address
motor.ADDR_MX_TORQUE_ENABLE       = 24;           % Control table address is different in Dynamixel model
motor.ADDR_MX_GOAL_POSITION       = 30;
motor.ADDR_MX_PRESENT_POSITION    = 36;
motor.ADDR_MX_TORQUE_LOAD         = 40;
motor.ADDR_MX_MOVING_SPEED        = 32;
motor.ADDR_MX_MOVING              = 46;

% Protocol version
motor.PROTOCOL_VERSION            = 1.0;          % See which protocol version is used in the Dynamixel

% Default setting
motor.BAUDRATE                    = 1000000;
motor.DEVICENAME                  = 'COM3';       % Check which port is being used on your controller
% ex) Windows: 'COM1'   Linux: '/dev/ttyUSB0' Mac: '/dev/tty.usbserial-*'

motor.TORQUE_ENABLE               = 1;            % Value for enabling the torque
motor.TORQUE_DISABLE              = 0;            % Value for disabling the torque
motor.DXL_MINIMUM_POSITION_VALUE  = 0;            % Dynamixel will rotate between this value
motor.DXL_MAXIMUM_POSITION_VALUE  = 1023;         % and this value (note that the Dynamixel would not move when the position value is out of movable range. Check e-manual about the range of the Dynamixel you use.)
% motor.DXL_MOVING_STATUS_THRESHOLD = 25;           % Dynamixel moving status threshold
motor.DXL_MOVING_STATUS_THRESHOLD = 15;           % Dynamixel moving status threshold
motor.DXL_MAXIMUM_LOAD = 1.5; %[N*m]              % Dynamixel stalling load

motor.COMM_SUCCESS                = 0;            % Communication Success result value
motor.COMM_TX_FAIL                = -1001;        % Communication Tx Failed

% Initialize PortHandler Structs
% Set the port path
% Get methods and members of PortHandlerLinux or PortHandlerWindows
motor.port_num = portHandler(motor.DEVICENAME);

% Initialize PacketHandler Structs
packetHandler();

% Data Byte Length
motor.LEN_MX_GOAL_POSITION        = 2;
motor.LEN_MX_PRESENT_POSITION     = 2;
motor.LEN_MX_MOVING_SPEED         = 2;
motor.LEN_MX_MOVING               = 1;
motor.LEN_MX_TORQUE_LOAD          = 2;

% Initialize Groupsyncwrite instance
motor.group_num_goal = groupSyncWrite(motor.port_num, motor.PROTOCOL_VERSION, motor.ADDR_MX_GOAL_POSITION, motor.LEN_MX_GOAL_POSITION);
motor.group_num_speed = groupSyncWrite(motor.port_num, motor.PROTOCOL_VERSION, motor.ADDR_MX_MOVING_SPEED, motor.LEN_MX_MOVING_SPEED);

% Initialize Groupbulkread Structs
motor.group_num_read = groupBulkRead(motor.port_num, motor.PROTOCOL_VERSION);

motor.dxl_addparam_result = false;

% User Parameters

motor.ANGLE_UNIT = deg2rad(300)/1024;
motor.SPEED_UNIT = 0.111*(2*pi)/60;

% Open port
if (openPort(motor.port_num))
    fprintf('Succeeded to open the port!\n');
else
    closePort(motor.port_num)
    unloadlibrary(motor.lib_name);
    fprintf('Failed to open the port!\n');
    input('Press any key to terminate...\n');
    
    return;
end


% Set port baudrate
if (setBaudRate(motor.port_num, motor.BAUDRATE))
    fprintf('Succeeded to change the baudrate!\n');
else
    unloadlibrary(motor.lib_name);
    fprintf('Failed to change the baudrate!\n');
    input('Press any key to terminate...\n');
    return;
end


% Enable Dynamixel Torque

for p = 1:18
    
    motor.DXL_ID = p;
    
    write1ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, motor.DXL_ID, motor.ADDR_MX_TORQUE_ENABLE, motor.TORQUE_ENABLE);
    motor.dxl_comm_result = getLastTxRxResult(motor.port_num, motor.PROTOCOL_VERSION);
    motor.dxl_error = getLastRxPacketError(motor.port_num, motor.PROTOCOL_VERSION);
    if motor.dxl_comm_result ~= motor.COMM_SUCCESS
        fprintf('%s\n', getTxRxResult(motor.PROTOCOL_VERSION, motor.dxl_comm_result));
    elseif motor.dxl_error ~= 0
        fprintf('%s\n', getRxPacketError(motor.PROTOCOL_VERSION, motor.dxl_error));
    else
        fprintf('Dynamixel %02d has been successfully connected \n', motor.DXL_ID);
    end
end
