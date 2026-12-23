from typing import Optional, Literal
from pydantic import BaseModel, Field


class CustomerInfo(BaseModel):
    """客户信息"""

    name: str = Field(description="客户姓名")
    phone: str = Field(description="电话号码")
    email: Optional[str] = Field("未提供", description="邮箱")
    issue: str = Field(description="问题描述")
    # 使用 Literal 直接限定字面量值
    urgency: Literal["低", "中", "高"] = Field(description="紧急程度")
