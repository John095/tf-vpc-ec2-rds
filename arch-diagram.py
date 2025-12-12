from diagrams import Diagram, Cluster, Edge
from diagrams.aws.network import VPC, InternetGateway, PublicSubnet, PrivateSubnet
from diagrams.aws.compute import EC2
from diagrams.aws.database import RDS

# Configure diagram attributes
graph_attr = {
    "fontsize": "16",
    "bgcolor": "white",
    "pad": "0.5"
}

with Diagram("AWS VPC Architecture", 
             show=False, 
             direction="TB",
             graph_attr=graph_attr,
             filename="aws_architecture"):
    
    # Internet
    internet = InternetGateway("Internet Gateway")
    
    # VPC with subnets
    with Cluster("AWS VPC (10.0.0.0/16)"):
        
        # Public Subnets
        with Cluster("Public Subnets"):
            ec2_instances = [
                EC2("EC2 Instance 1"),
                EC2("EC2 Instance 2")
            ]
        
        # Private Subnets
        with Cluster("Private Subnets"):
            database = RDS("RDS PostgreSQL")
        
        # Connections
        # Internet Gateway connects to EC2 instances
        for ec2 in ec2_instances:
            internet >> Edge(color="darkblue") >> ec2
        
        # EC2 instances connect to RDS
        for ec2 in ec2_instances:
            ec2 >> Edge(color="darkgreen") >> database